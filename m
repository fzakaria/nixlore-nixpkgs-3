From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: Allow disabling the network interface.
Date: Thu, 11 Dec 2014 23:04:13 +0000
Message-ID: <5300.c66705674@nixpkgs.nixlore.dev>
In-Reply-To: <5300@nixpkgs.nixlore.dev>
References: <5300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5300#issuecomment-66705674
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It think you should use mkMerge to merge multiple mkIf.
