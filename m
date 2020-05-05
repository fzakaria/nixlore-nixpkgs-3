From: "datafoo" <datafoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Concerning logs linked to networking.interfaces.<name?>.tempAddress
Date: Tue, 05 May 2020 07:01:31 +0000
Message-ID: <86761.c623888042@nixpkgs.nixlore.dev>
In-Reply-To: <86761@nixpkgs.nixlore.dev>
References: <86761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86761#issuecomment-623888042
X-GitHub-Login: datafoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am positive the interface exists. I also tested the same configuration on a VMware virtual machine and the same message is logged with the interface named `ens33`.

I am in the process of a whitelisting all logs in my server with `services.journalwatch` and I want to make sure I don't whitelist message that are actual problems. If you tell me it is OK, I will take your word for it and whitelist this log message.
