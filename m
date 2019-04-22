From: "nathantalewis" <nathantalewis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minecraft: update launcher - WIP
Date: Mon, 22 Apr 2019 20:00:48 +0000
Message-ID: <22617.c485532727@nixpkgs.nixlore.dev>
In-Reply-To: <22617@nixpkgs.nixlore.dev>
References: <22617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22617#issuecomment-485532727
X-GitHub-Login: nathantalewis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cpages, I was able to find a workaround that allowed me to use the old launcher with forge. It turns out there was an empty string in a url field of the forge version json file. I just added the correct url for the version I was using at everything was happy.
