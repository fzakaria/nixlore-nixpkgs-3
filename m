From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] pam: Support Google Authenticator for OTPs
Date: Thu, 07 Dec 2017 21:16:19 +0000
Message-ID: <21930.c350096631@nixpkgs.nixlore.dev>
In-Reply-To: <21930@nixpkgs.nixlore.dev>
References: <21930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21930#issuecomment-350096631
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aneeshusa, please take another look.

I've updated this to make sure that local sessions will not require OTP -- yes, for a while there I needed an OTP to run chsh. Oops. The code in this commit should be fine, however.

It'd be straightforward to enable this for the other OTP mechanisms that are already supported, but I'd prefer to submit this and ping the relevant maintainers first.
