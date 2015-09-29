From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: claws-mail-3.12.0: Won't build against webkitgtk2, missing icu
Date: Tue, 29 Sep 2015 13:48:34 +0000
Message-ID: <10099.c144065489@nixpkgs.nixlore.dev>
In-Reply-To: <10099@nixpkgs.nixlore.dev>
References: <10099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10099#issuecomment-144065489
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not a direct dependency of webkit either but goes through `harfbuzz-icu`. Let me have a closer look. (Testing will take me quite some time, I'm afraid.)
