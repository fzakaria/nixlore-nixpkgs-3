From: "timor" <timor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: slic3r gui fails
Date: Sat, 08 Oct 2016 15:09:39 +0000
Message-ID: <19271.c252429564@nixpkgs.nixlore.dev>
In-Reply-To: <19271@nixpkgs.nixlore.dev>
References: <19271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19271#issuecomment-252429564
X-GitHub-Login: timor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After some digging it looks like the glWindowsPos4\* symbols are missing from libGL.so, but I am not sure they are supposed to be there in the first place. However, they are required by the perl OpenGL bindings.
