@php
    /** @var string|null $brandLogoUrl */
    $size = $size ?? 26;
    $name = $name ?? 'OKELaundry';
@endphp
<span style="display:inline-flex;align-items:center;gap:10px;font-weight:700">
  @if (!empty($brandLogoUrl))
    <img src="{{ $brandLogoUrl }}" alt="{{ $name }}" style="height:{{ $size }}px;width:auto;display:block;border-radius:6px;background:rgba(255,255,255,.06);padding:2px" />
  @else
    <span>{{ $name }}</span>
    <span class="logo-dot"></span>
  @endif
</span>
