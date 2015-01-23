From: "ocharles" <ocharles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PostgreSQL cannot be reloaded in place for routine configuration changes
Date: Fri, 23 Jan 2015 21:13:02 +0000
Message-ID: <5915.c71266915@nixpkgs.nixlore.dev>
In-Reply-To: <5915@nixpkgs.nixlore.dev>
References: <5915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5915#issuecomment-71266915
X-GitHub-Login: ocharles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure, but I'm wondering if we should provide a reload command to do that anyway. Maybe the official module will still restart by default, but at least users have the option of `mkForce`ing `restartIfChanged` to `false` and using the reload behaviour.
