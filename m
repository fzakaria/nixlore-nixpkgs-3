From: "PierreR" <PierreR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools.pullImage does not handle "/"
Date: Thu, 07 Sep 2017 21:37:02 +0000
Message-ID: <20435.c327934043@nixpkgs.nixlore.dev>
In-Reply-To: <20435@nixpkgs.nixlore.dev>
References: <20435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20435#issuecomment-327934043
X-GitHub-Login: PierreR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is actually fixed by 8d3cb0af9e24b867df45fc7f35eddbf3e4449404 but it did not make it for `17.03` apparently.

@domenkozar closing the issue might be less deceptive ;-)
