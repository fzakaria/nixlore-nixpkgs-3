From: "uvNikita" <uvNikita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: containers: reload fails with user namespace enabled
Date: Sat, 09 Mar 2019 14:03:57 +0000
Message-ID: <57087.c471179805@nixpkgs.nixlore.dev>
In-Reply-To: <57087@nixpkgs.nixlore.dev>
References: <57087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57087#issuecomment-471179805
X-GitHub-Login: uvNikita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@arianvp thanks for the input! It's unfortunate that this is the case. During my tests so far everything works correctly as long as you stop and start containers when configuration changes instead of reloading them. So I'm considering if that's an acceptable compromise for me to get containers with user namespace :)
