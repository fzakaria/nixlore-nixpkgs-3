From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Meta issue about kernel features dependencies
Date: Sun, 27 May 2018 00:00:41 +0000
Message-ID: <41103.c392295555@nixpkgs.nixlore.dev>
In-Reply-To: <41103@nixpkgs.nixlore.dev>
References: <41103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41103#issuecomment-392295555
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@symphorien Your system wouldn't work outside of NixOS for example.

He wants to have it as part of the responsibility of the packager, not as part of the person who creates a module. I agree that the packager is the best person to specify required kernel modules.

There should also be flags to ignore this feature.
