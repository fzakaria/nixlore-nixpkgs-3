From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acme service: generate a CA for self-signed certificate
Date: Wed, 11 Apr 2018 15:43:42 +0000
Message-ID: <38372.c380499742@nixpkgs.nixlore.dev>
In-Reply-To: <38372@nixpkgs.nixlore.dev>
References: <38372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38372#issuecomment-380499742
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aha ok. Still, seems like it could be an upstream feature "please make some
temp certs where you will be writing the real ones"

On Wed, Apr 11, 2018 at 5:35 PM Nikolay Amiantov <notifications@github.com>
wrote:

> @wmertens <https://github.com/wmertens> The point is to make *some* test
> certificates so that nginx can start (it fails otherwise without a cert at
> all) and simp_le can then replace them with proper certs.
>
> —
> You are receiving this because you were mentioned.
>
>
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/38372#issuecomment-380496853>, or mute
> the thread
> <https://github.com/notifications/unsubscribe-auth/AADWlkalx0GE48J36ZCKjrNr0ybRSangks5tniLSgaJpZM4TEvPF>
> .
>
