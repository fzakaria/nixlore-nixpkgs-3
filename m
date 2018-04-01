From: "clacke" <clacke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libseccomp: only on Linux
Date: Sun, 01 Apr 2018 03:45:54 +0000
Message-ID: <38280.c377741574@nixpkgs.nixlore.dev>
In-Reply-To: <38280@nixpkgs.nixlore.dev>
References: <38280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38280#issuecomment-377741574
X-GitHub-Login: clacke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been trying to understand how meta.available works, and I've been confused that it's always `true`. Is that because I have `allowBroken`? That actually makes sense. :-)
