From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hover: init at 0.43.0
Date: Tue, 18 Feb 2020 00:00:50 +0000
Message-ID: <80075.c587208755@nixpkgs.nixlore.dev>
In-Reply-To: <80075@nixpkgs.nixlore.dev>
References: <80075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80075#issuecomment-587208755
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

oh, you need to propagate build dependencies so they are available during run. You might be better off using `buildFHSUserEnv`
