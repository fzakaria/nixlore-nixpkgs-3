From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bazel: 1.2.1 -> 2.0.0
Date: Tue, 28 Jan 2020 21:35:41 +0000
Message-ID: <76851.c579467597@nixpkgs.nixlore.dev>
In-Reply-To: <76851@nixpkgs.nixlore.dev>
References: <76851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76851#issuecomment-579467597
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with @deliciouslytyped.
 
Just because Bazel releases a new version that doesn't mean everyone should stop what they are doing and update to the latest Bazel version.

Is there a reason we can't have multiple bazel versions? I mean we've done that for others as well and it would probably not hurt allowing consumers of nixpkgs use older versions of Bazel. Especially if Bazel (rightfully) breaks things on the next major version it might be wise to just keep the old version around. For how long? I don't know. Does it hurt us carrying multiple versions? Probably not, we just provide the same loose guarantees as we currently do. Stuff might just not be use able (as it is right now).
