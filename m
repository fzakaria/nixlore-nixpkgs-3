From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dejadup init:34.2.
Date: Sat, 20 Aug 2016 12:57:47 +0000
Message-ID: <17844.c241198806@nixpkgs.nixlore.dev>
In-Reply-To: <17844@nixpkgs.nixlore.dev>
References: <17844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17844#issuecomment-241198806
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, I'm unsure why `vala` would need `libsecret` as an input at all. What I imagine is:
- `vala` (the language)
- `libsecret` (the library, needs `vala` for bindings)
- `dejadup` (the application, needs both of them)

To tell you the truth, I'm not really familiar with Vala or its NixOS infrastructure so I can be just plain wrong with my assumptions.
