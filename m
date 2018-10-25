From: "DIzFer" <DIzFer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document NixOS configuration profiles
Date: Thu, 25 Oct 2018 08:38:38 +0000
Message-ID: <48563.c432964311@nixpkgs.nixlore.dev>
In-Reply-To: <48563@nixpkgs.nixlore.dev>
References: <48563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48563#issuecomment-432964311
X-GitHub-Login: DIzFer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, so I've been exercising my docbook and I've now written (copied the profiles, mostly) drafts for almost every module, at the [profiles-documentation branch of my nixpkgs](https://github.com/dizfer/nixpkgs/tree/profiles-documentation). "Almost", because clone-config is a placeholder and qemu-guest isn't even there. But I figured it was as good time as any to ask for input and review before formally submitting it to Nixpkgs.

The Profiles chapter edit slipped into the All Hardware commit. And while I'm at it, I'm not sure I shoved this chapter into the most appropiate part (is "part" the right term for this?).

@joachifm You mentioned having a draft for the hardened section, we may proceed as you wish with that. I tried to be concise, but maybe in excess, so I'd like more eyes on this to confirm it's fine, and I am obviously open to replacing basically all of it with better and more in-depth explanations. This is but a draft, after all.
