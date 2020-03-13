From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcc: fix building cross-compiler on 32-bit host platforms
Date: Fri, 13 Mar 2020 21:10:32 +0000
Message-ID: <82510.c598912859@nixpkgs.nixlore.dev>
In-Reply-To: <82510@nixpkgs.nixlore.dev>
References: <82510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82510#issuecomment-598912859
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we just get rid of that `is64bit` check?, or make it just guard the `lib64` part? I rather just delete stupid conditional code than hack around it.
