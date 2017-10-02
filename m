From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hydra service fails to start in NixOS 17.09
Date: Mon, 02 Oct 2017 19:53:57 +0000
Message-ID: <30004.c333645913@nixpkgs.nixlore.dev>
In-Reply-To: <30004@nixpkgs.nixlore.dev>
References: <30004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30004#issuecomment-333645913
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I expect this is a problem that only occurs when upgrading (migration?)-- we have a test for Hydra on a clean configuration which seems to work when I try it locally.

Can't find the hydra job that runs the tests but I'm sure it's there :).

What postgres version did you use previously, and which is it using now?
What's the status of the postgres service?
