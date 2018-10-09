From: "mikesperber" <mikesperber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wxmac fails to build due to missing CF functions
Date: Tue, 09 Oct 2018 06:43:29 +0000
Message-ID: <48065.c428078559@nixpkgs.nixlore.dev>
In-Reply-To: <48065@nixpkgs.nixlore.dev>
References: <48065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48065#issuecomment-428078559
X-GitHub-Login: mikesperber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I looked into that for a while, but the references to the now-unsupported FSRef type are pretty widespread in the wxmac codebase. :-(

(I don't need wxmac directly, but erlang depends on it.)
