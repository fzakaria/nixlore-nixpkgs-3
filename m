From: "mz-pdm" <mz-pdm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: autoupgrade not run when the machine doesn't run all the time
Date: Fri, 15 Jul 2016 15:14:37 +0000
Message-ID: <15689.c232979976@nixpkgs.nixlore.dev>
In-Reply-To: <15689@nixpkgs.nixlore.dev>
References: <15689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15689#issuecomment-232979976
X-GitHub-Login: mz-pdm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grahamc: The computer is on during the set time. Let's say it boots on at 9:00 but the job is not run at 11:45 even when the computer is running since 9:00. As you can see from the systemd output above, systemd apparently doesn't want to run the timer the first day after boot for some mysterious reason. And I shutdown the computer in the evening so the job is never run.
