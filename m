From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] leksah: add the appropriate deps (don't merge)
Date: Tue, 13 Oct 2015 22:16:39 +0000
Message-ID: <10351.c147869864@nixpkgs.nixlore.dev>
In-Reply-To: <10351@nixpkgs.nixlore.dev>
References: <10351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10351#issuecomment-147869864
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had propagated build inputs in mind, which could lead to adding it multiple times nevertheless, though I'm not sure why would anyone add the hook into _propagated_ build inputs. It might be some other cause.
