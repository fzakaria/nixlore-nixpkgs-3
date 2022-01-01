From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kontact does find Kontact/Plugin service type -> empty window
Date: Sat, 01 Jan 2022 07:19:46 +0000
Message-ID: <41426.c1003518965@nixpkgs.nixlore.dev>
In-Reply-To: <41426@nixpkgs.nixlore.dev>
References: <41426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41426#issuecomment-1003518965
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Interestingly, I do not have a fully blank window, but 'only':
> 
>     * the problem described in [Akregator bug: Plugin library 'kde_grantlee_plugin' not found. #96255](https://github.com/NixOS/nixpkgs/issues/96255) (e. g. akregator not being able to show the content of emails)
> 
>     * and kmail not showing any mail bodies (e. g. sender, receiver, attachments, etc. are displayed correctly, but the body itself stays empty)
> 

That is exactly the behaviour I'm seeing, and the above fixes it for me.

Should this be closed as a dup of https://github.com/NixOS/nixpkgs/issues/129442?
