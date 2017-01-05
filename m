From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability Roundup 16
Date: Thu, 05 Jan 2017 05:56:10 +0000
Message-ID: <21642.c270569897@nixpkgs.nixlore.dev>
In-Reply-To: <21642@nixpkgs.nixlore.dev>
References: <21642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21642#issuecomment-270569897
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We're safe on gstreamer-plugins-good as we already have the release with the fix.

Tracker doesn't have a CVE but Fedora somehow sandboxed tracker. I think this is not applicable for us for now.

pycrypto is fixed by https://github.com/NixOS/nixpkgs/commit/fe9373460c08c83449657b22c026c806bec92d21.
