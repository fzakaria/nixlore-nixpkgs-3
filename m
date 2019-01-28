From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pantheon: init at 5.0
Date: Mon, 28 Jan 2019 09:05:03 +0000
Message-ID: <48637.c458047245@nixpkgs.nixlore.dev>
In-Reply-To: <48637@nixpkgs.nixlore.dev>
References: <48637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48637#issuecomment-458047245
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yay! I apologize if I'm using a slightly dated version, but in case it's useful...
> 
> I ran into an assert failure due to bad pname usage (this may have been reverted on master but I like it so kept it), fix was relatively straightforward. Please apply if this looks good, or bug me and I'll make a PR or something :).
> 
> [dtzWill@663293e](https://github.com/dtzWill/nixpkgs/commit/663293e272f7cec935901859b2d0526be1d70c49)

Yeah I actually wanted to switch to `repoName` and jtojnar also suggested `appName` or `projectName`.
I think `repoName` or `projectName ` would make the most sense for what's it's used for.

It would be really nice if you'd pr that for all pantheon :smile:  :sparkle:
