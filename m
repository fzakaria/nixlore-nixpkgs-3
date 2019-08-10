From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] virtualbox: 6.0.8 -> 6.0.10
Date: Sat, 10 Aug 2019 11:45:51 +0000
Message-ID: <66405.c520142569@nixpkgs.nixlore.dev>
In-Reply-To: <66405@nixpkgs.nixlore.dev>
References: <66405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66405#issuecomment-520142569
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NeQuissimus we should now be able to re-enable UART in the virtualbox tests, as the upstream bug should be fixed according to the release notes:

> Serial: fixed guru meditation when raw mode is enabled (bug [18632](https://www.virtualbox.org/ticket/18632))

see https://github.com/NixOS/nixpkgs/pull/60943 for context.

cc @ambrop72
