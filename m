From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] taskserver: Export pki generator script
Date: Sun, 11 Oct 2015 19:55:10 +0000
Message-ID: <10251.c147239453@nixpkgs.nixlore.dev>
In-Reply-To: <10251@nixpkgs.nixlore.dev>
References: <10251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10251#issuecomment-147239453
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor It needs to be propagated because the script is run by the user or at least by a service installing the appropriate certificates it generates with the scripts (#7771).

Feedback is good, I'll wait until all things are cleared.
