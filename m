From: "sheenobu" <sheenobu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Slack URL handler
Date: Tue, 10 Jan 2017 01:45:07 +0000
Message-ID: <18791.c271462956@nixpkgs.nixlore.dev>
In-Reply-To: <18791@nixpkgs.nixlore.dev>
References: <18791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18791#issuecomment-271462956
X-GitHub-Login: sheenobu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@layus 

The generated .desktop file looks good and xdg-mime query default x-scheme-handler/slack still reports slack.desktop but my browser (Chromium) decides to open slack via xdg-open, and xdg-open just launches a new chromium window. I'm going to try in an isolated vm to filter out any local garbage.
