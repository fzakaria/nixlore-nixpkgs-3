From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] claws-mail: Fix fancy plugin
Date: Sun, 13 Dec 2015 16:58:24 +0000
Message-ID: <11680.c164277208@nixpkgs.nixlore.dev>
In-Reply-To: <11680@nixpkgs.nixlore.dev>
References: <11680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11680#issuecomment-164277208
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In time it would be nice to create a hook in `shared_mime_info` to extend `gappsWrapperArgs` automatically when in build inputs. (It might cause a larger rebuild, though.)
