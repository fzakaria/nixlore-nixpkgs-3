From: "eonpatapon" <eonpatapon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] test: set machines fqdn in /etc/hosts
Date: Sun, 30 Dec 2018 16:27:48 +0000
Message-ID: <51661.c450571567@nixpkgs.nixlore.dev>
In-Reply-To: <51661@nixpkgs.nixlore.dev>
References: <51661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51661#issuecomment-450571567
X-GitHub-Login: eonpatapon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have some tests with multiple VMs where the application wants to resolve fqdn names of machines. So instead of setting up a DNS server for this, it's easier to have them in /etc/hosts
