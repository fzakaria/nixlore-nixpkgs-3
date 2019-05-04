From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kupfer 319 fails to build in unstable
Date: Sat, 04 May 2019 12:44:27 +0000
Message-ID: <60498.c489323725@nixpkgs.nixlore.dev>
In-Reply-To: <60498@nixpkgs.nixlore.dev>
References: <60498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60498#issuecomment-489323725
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse Use `strictDeps = false` instead of incorrectly placing the GI to `buildInputs`. Also add a comment next to `python36Packages`.
