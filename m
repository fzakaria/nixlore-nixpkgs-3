From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PostgreSQL cannot be reloaded in place for routine configuration changes
Date: Tue, 14 Feb 2017 07:02:58 +0000
Message-ID: <5915.c279624643@nixpkgs.nixlore.dev>
In-Reply-To: <5915@nixpkgs.nixlore.dev>
References: <5915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5915#issuecomment-279624643
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

writing the proper test is blocked by https://github.com/NixOS/nixpkgs/issues/20886, IMO. I'm very slowly working on this front.

Though, I can reuse your PG test, the only change would be add `imports = [ ./postgresql-reloadable.nix ];`
