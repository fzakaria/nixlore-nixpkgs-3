From: "alunduil" <alunduil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-timesyncd fails at step STATE_DIRECTORY on semi-clean install
Date: Thu, 03 Oct 2019 03:36:06 +0000
Message-ID: <64922.c537769944@nixpkgs.nixlore.dev>
In-Reply-To: <64922@nixpkgs.nixlore.dev>
References: <64922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64922#issuecomment-537769944
X-GitHub-Login: alunduil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@arianvp adding that logging didn't seem to get anything extra in the journal but I do have a paste with my current output (all of it so it's a bit long): https://gist.github.com/alunduil/8c3a8ad7ccc679fd12c20171377ddf54

If I can figure out the gdb debugging process reasonably well, I'll try that next but I will be pretty busy until next week.
