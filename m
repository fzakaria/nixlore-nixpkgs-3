From: "johnramsden" <johnramsden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onboard: 1.4.1
Date: Thu, 07 Dec 2017 00:28:58 +0000
Message-ID: <24986.c349820746@nixpkgs.nixlore.dev>
In-Reply-To: <24986@nixpkgs.nixlore.dev>
References: <24986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24986#issuecomment-349820746
X-GitHub-Login: johnramsden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar Interesting. How exactly would I go about replacing the check command that's run with `dbus-run-session -- make check`. In the example given dbus is used to run a shell before the check command. Should I just disable checks and run it manually with `dbus-run-session -- make check`?
