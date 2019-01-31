From: "Nadrieril" <Nadrieril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/wallabag: init
Date: Thu, 31 Jan 2019 15:45:17 +0000
Message-ID: <54863.c459392765@nixpkgs.nixlore.dev>
In-Reply-To: <54863@nixpkgs.nixlore.dev>
References: <54863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54863#issuecomment-459392765
X-GitHub-Login: Nadrieril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the service running with this configuration on my server, and so far it seems to work well. I have only tried with postgresql, but sqlite should work since you can override the database location as needed.
