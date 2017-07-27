From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cc-wrapper: Hygiene and `set -u`
Date: Thu, 27 Jul 2017 17:54:12 +0000
Message-ID: <27672.c318437691@nixpkgs.nixlore.dev>
In-Reply-To: <27672@nixpkgs.nixlore.dev>
References: <27672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27672#issuecomment-318437691
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cstrahan Indeed that is exactly the flaw I'm worried about. I'm not sure what to do about that, considering the order of flags does matter.
