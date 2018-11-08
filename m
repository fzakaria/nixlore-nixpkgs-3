From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: init at 11.5.0
Date: Thu, 08 Nov 2018 09:20:10 +0000
Message-ID: <48911.c436926703@nixpkgs.nixlore.dev>
In-Reply-To: <48911@nixpkgs.nixlore.dev>
References: <48911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48911#issuecomment-436926703
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI the borg is currently experiencing similar issues on aarch64 in #49453, did all of you test the Linux build with sandbox enabled?

@bobvanderlinden it would be awesome if you could rerun (if the logs are missing) and post the log output into a github gist if possible :)

EDIT: I compiled nodejs v11 locally on my machine (x86-linux) and it works here as well...
