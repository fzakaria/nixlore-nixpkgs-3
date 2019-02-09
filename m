From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Please also check the log file at "/dev/null" for additional information.
Date: Sat, 09 Feb 2019 17:59:16 +0000
Message-ID: <44348.c462065413@nixpkgs.nixlore.dev>
In-Reply-To: <44348@nixpkgs.nixlore.dev>
References: <44348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44348#issuecomment-462065413
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, the journal works.

Maybe there is a more elegant solution than `"-logfile" "/dev/null"` in 2019? Or should i report it upstream to get a better error message in case journald is used?

Like: "Please also check the logs in the journal."

Right now it's confusing for the user.
