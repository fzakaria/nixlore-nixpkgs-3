From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Opera is out of date
Date: Tue, 22 May 2018 12:05:33 +0000
Message-ID: <40780.c390965849@nixpkgs.nixlore.dev>
In-Reply-To: <40780@nixpkgs.nixlore.dev>
References: <40780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40780#issuecomment-390965849
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Out of date doesn't necessarily imply insecure, although with browsers that's probably a fair assumption.

Hmm, hey magic update bot, would it be possible to include opera? Or are unfree not supported? cc @ryantm .

We may want to rig a basic test to ensure it runs (iirc we have something for Firefox, don't remember what it does).  I do know Borg and Hydra wont test if unfree but still might help auto-updating.
