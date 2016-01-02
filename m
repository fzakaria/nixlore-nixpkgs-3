From: "mogorman" <mogorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hexchat and xchat both dont seem to talk to spell checking thats installed?
Date: Sat, 02 Jan 2016 05:06:38 +0000
Message-ID: <10825.c168364740@nixpkgs.nixlore.dev>
In-Reply-To: <10825@nixpkgs.nixlore.dev>
References: <10825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10825#issuecomment-168364740
X-GitHub-Login: mogorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it turns out hexchat loads the enchant library of spell check at run time https://github.com/hexchat/hexchat/blob/master/src/fe-gtk/sexy-spell-entry.c#L157-L205  .  I did an inotifywatch on the enchant libraries and they are not being touched.  how do i show hexchat where the so files are in a correct way?
