From: "jgeerds" <jgeerds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add triumph-adler printing driver
Date: Tue, 05 Jan 2016 18:48:33 +0000
Message-ID: <8403.c169094539@nixpkgs.nixlore.dev>
In-Reply-To: <8403@nixpkgs.nixlore.dev>
References: <8403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8403#issuecomment-169094539
X-GitHub-Login: jgeerds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor: Not really. I just figured out that I can print without a special printing driver. CUPS automatically detects the network printer via `dnssd` (avahi) and speaks a generic protocol called `ipp`. No further configuration needed :+1: 

You have to enable avahi on your machine to make it work of course.
