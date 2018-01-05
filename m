From: "bkchr" <bkchr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdeconnect: Mounting phone's filesystem relies on `sshfs`
Date: Fri, 05 Jan 2018 14:41:38 +0000
Message-ID: <33442.c355570291@nixpkgs.nixlore.dev>
In-Reply-To: <33442@nixpkgs.nixlore.dev>
References: <33442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33442#issuecomment-355570291
X-GitHub-Login: bkchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, at least the sshfs dependency would be nice. Maybe we could start another try. 

@FRidh What would you say about a new pr, where `sshfs` is made an optional dependency?
