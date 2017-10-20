From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker tools: fix pull image function
Date: Fri, 20 Oct 2017 22:35:09 +0000
Message-ID: <26131.c338337889@nixpkgs.nixlore.dev>
In-Reply-To: <26131@nixpkgs.nixlore.dev>
References: <26131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26131#issuecomment-338337889
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another downside of this PR - private registry (like Amazon ECR) auth was lost.
