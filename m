From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] network-interfaces: Add the ability to create bond devices
Date: Mon, 30 Dec 2013 13:38:22 +0000
Message-ID: <1432.c31345917@nixpkgs.nixlore.dev>
In-Reply-To: <1432@nixpkgs.nixlore.dev>
References: <1432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1432#issuecomment-31345917
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bluescreen303: If the interface never comes up, I think systemd will stop the service after 90 seconds and mark it as failed. I haven't tested it.
