From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] update Kokkinizita packages
Date: Fri, 12 Oct 2018 13:02:48 +0000
Message-ID: <48007.c429317885@nixpkgs.nixlore.dev>
In-Reply-To: <48007@nixpkgs.nixlore.dev>
References: <48007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48007#issuecomment-429317885
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48007&attempt_id=93386ebe-7a0e-4b3b-baa3-41d6f4eceeb1)

Attempted: aeolus, tetraproc, zita-alsa-pcmi, zita-convolver, zita-resampler, libclthreads, libclxclient

Partial log (click to expand)
```
install -m 755 libzita-resampler.so.1.6.2 /nix/store/i05cqkb6h9hz59l40smqd5f16fbxi1j2-zita-resampler-1.6.2/lib
ln -sf libzita-resampler.so.1.6.2 /nix/store/i05cqkb6h9hz59l40smqd5f16fbxi1j2-zita-resampler-1.6.2/lib/libzita-resampler.so
post-installation fixup
/nix/store/20nzimbaclilzf11l7gj51h9cgryykay-aeolus-0.9.7
/nix/store/j5z1h1yaxj78hfnd51kh680wfwh38yfc-tetraproc-0.8.6
/nix/store/aqjc07iiyksapgiy3qc2jlj9zd7icrji-zita-alsa-pcmi-0.3.2
/nix/store/71pc6gh1zbxkxcixfxm1hmmy1q8vgf5k-zita-convolver-4.0.3
/nix/store/i05cqkb6h9hz59l40smqd5f16fbxi1j2-zita-resampler-1.6.2
/nix/store/di0clpya3m5y69718jg2f19yb0qdjfca-libclthreads-2.4.2
/nix/store/ad77aglscb2kzwd9qm10cmh4i7if7d9p-libclxclient-3.9.2
```
