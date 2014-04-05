From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: graphite database has incorrect permissions
Date: Sat, 05 Apr 2014 18:57:26 +0000
Message-ID: <1745.c39647530@nixpkgs.nixlore.dev>
In-Reply-To: <1745@nixpkgs.nixlore.dev>
References: <1745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1745#issuecomment-39647530
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sadly no, i made a mistake in last pull request. I have to implemnt
`systemd.services.<name>.createDirs`
On Apr 5, 2014 6:40 PM, "Shea Levy" notifications@github.com wrote:

> @offlinehacker https://github.com/offlinehacker That PR is closed now,
> is there a fix to this?
>
> ##
>
> Reply to this email directly or view it on GitHubhttps://github.com/NixOS/nixpkgs/issues/1745#issuecomment-39643480
> .
