From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.googletrans: init at 2.4.0
Date: Thu, 20 Feb 2020 17:27:55 +0000
Message-ID: <80430.c589213103@nixpkgs.nixlore.dev>
In-Reply-To: <80430@nixpkgs.nixlore.dev>
References: <80430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80430#issuecomment-589213103
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tests occur in a sandbox (they don't have access to network), you don't have to worry about it pinging any service
