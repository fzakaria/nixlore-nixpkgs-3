From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: propagate man and info to propagated-build-inputs
Date: Tue, 07 Aug 2018 15:40:03 +0000
Message-ID: <44516.c411102004@nixpkgs.nixlore.dev>
In-Reply-To: <44516@nixpkgs.nixlore.dev>
References: <44516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44516#issuecomment-411102004
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Manually installing `.dev` outputs isn't going to work anyway because setup hooks won't be run. It's just not supported (currently).
