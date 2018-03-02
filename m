From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: inotify.max_user_instances default very low for using containers
Date: Fri, 02 Mar 2018 15:19:21 +0000
Message-ID: <36214.c369949587@nixpkgs.nixlore.dev>
In-Reply-To: <36214@nixpkgs.nixlore.dev>
References: <36214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36214#issuecomment-369949587
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think some desktop apps (e.g. https://confluence.jetbrains.com/display/IDEADEV/Inotify+Instances+Limit) also want to use many inotify instances, so I'd vote for increasing the default globally.
