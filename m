From: "outergod" <outergod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] freeipa: init at 4.4.3
Date: Sat, 18 Feb 2017 16:23:08 +0000
Message-ID: <22789.c280856071@nixpkgs.nixlore.dev>
In-Reply-To: <22789@nixpkgs.nixlore.dev>
References: <22789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22789#issuecomment-280856071
X-GitHub-Login: outergod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've addressed all of the issues you pointed out, @FRidh. `pki-core` doesn't have any tests for Python. All `nss` tests are now being run, but for one of them, an SSL server is started on port 1234, and I'm not sure what NixOS' policies are on tests like that.
