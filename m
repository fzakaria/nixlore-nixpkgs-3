From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exhibitor: init at 3.4.9
Date: Thu, 20 Jul 2017 09:21:40 +0000
Message-ID: <27508.c316647756@nixpkgs.nixlore.dev>
In-Reply-To: <27508@nixpkgs.nixlore.dev>
References: <27508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27508#issuecomment-316647756
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@volth I am concerned about adding big generated text files to nixpkgs as this would slow down git (I did this mistakes in a project once) and increase the channel size. Re-uploading (maybe to gist.github.com) does not seem problematic too me. When somebody updates the package does the `project-info.json` not to be regenerated anyway?
