From: "BlackEdder" <BlackEdder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dmd: update to 2.066.1
Date: Thu, 13 Nov 2014 15:31:54 +0000
Message-ID: <4976.c62907704@nixpkgs.nixlore.dev>
In-Reply-To: <4976@nixpkgs.nixlore.dev>
References: <4976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4976#issuecomment-62907704
X-GitHub-Login: BlackEdder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I notice the travis build fails. This is because one of the derivatives (rdmd) fails, since it is out of date. Should I submit a separate pull request for rdmd or add it to this PR?
