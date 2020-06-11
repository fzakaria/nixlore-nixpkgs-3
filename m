From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Segfault in sudo or pam_ssh_agent_auth
Date: Thu, 11 Jun 2020 11:17:35 +0000
Message-ID: <83870.c642578399@nixpkgs.nixlore.dev>
In-Reply-To: <83870@nixpkgs.nixlore.dev>
References: <83870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83870#issuecomment-642578399
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

same issue here - the sourceforge repo is way old, there's a github mirror but not maintained either, and there's a fork of the mirror which includes fixes for openssl 1.1.1: https://github.com/eric-brechemier/pam_ssh_agent_auth
