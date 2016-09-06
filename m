From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: grantpt failed: Operation not permitted
Date: Tue, 06 Sep 2016 20:54:34 +0000
Message-ID: <17284.c245088059@nixpkgs.nixlore.dev>
In-Reply-To: <17284@nixpkgs.nixlore.dev>
References: <17284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17284#issuecomment-245088059
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should be fixed by https://github.com/NixOS/nixpkgs/pull/17822. Any workarounds involving the tty group should not be needed or used now.
