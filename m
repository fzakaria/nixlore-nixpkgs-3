From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pjsip: 2.8 -> 2.9
Date: Mon, 15 Jul 2019 04:02:29 +0000
Message-ID: <64366.rc303283061@nixpkgs.nixlore.dev>
In-Reply-To: <64366.patch.53506d9c1518@nixpkgs.nixlore.dev>
References: <64366@nixpkgs.nixlore.dev> <64366.patch.53506d9c1518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64366#discussion_r303283061
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/pjsip/fix-aarch64.patch b/pkgs/applications/networking/pjsip/fix-aarch64.patch
> @@ -0,0 +1,13 @@
> +--- a/aconfigure
> ++++ b/aconfigure
> +@@ -8945,6 +8945,10 @@
> +                                  ac_webrtc_instset=neon
> +                                  ac_webrtc_cflags="-DWEBRTC_ARCH_ARMV7 -mfloat-abi=hard -mfpu=neon"
> +                                  ;;
> ++                             arm64*|aarch64*)

would you mind submitting this to upstream?
