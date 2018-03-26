From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pantheon-terminal: window-size not saved
Date: Mon, 26 Mar 2018 12:50:48 +0000
Message-ID: <10171.c376154368@nixpkgs.nixlore.dev>
In-Reply-To: <10171@nixpkgs.nixlore.dev>
References: <10171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10171#issuecomment-376154368
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When i open a new terminal after all windows are closed, they have again the default size.

`[GLib-GIO] Using the 'memory' GSettings backend.  Your settings will not be saved or shared with other applications.`

This might be a solution: https://stackoverflow.com/a/45223897

I will look into it later.
