From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Okular now extremely slow at rendering EPUB documents
Date: Fri, 11 Mar 2016 07:10:16 +0000
Message-ID: <9644.c195228058@nixpkgs.nixlore.dev>
In-Reply-To: <9644@nixpkgs.nixlore.dev>
References: <9644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9644#issuecomment-195228058
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem does not seem to come from Qt itself. I have cherry-picked 16b40c7 on top of 7acbdcd, and okular is fast. Something else happens between 7acbdcd and 317dd06.

Any idea how to continue debugging ?
