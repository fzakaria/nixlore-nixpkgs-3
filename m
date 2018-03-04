From: "berdario" <berdario@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: On system with nsscache required "cannot find name for user"
Date: Sun, 04 Mar 2018 16:57:21 +0000
Message-ID: <36297.c370244592@nixpkgs.nixlore.dev>
In-Reply-To: <36297@nixpkgs.nixlore.dev>
References: <36297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36297#issuecomment-370244592
X-GitHub-Login: berdario
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uhm, good to know. But in this case it's not a system service. Every
program that requires to find information from /etc/passwd seems to have a
dependency on it (whoami, sudo, ssh, etc.)... So I don't think I can change
the LD_LIBRARY_PATH of a single system

Sent from mobile. Please excuse my brevity.

On 4 Mar 2018 16:14, "Tuomas Tynkkynen" <notifications@github.com> wrote:
