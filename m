From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evince: add shared_mime_info dir to XDG_DATA_DIRS env variable
Date: Sat, 26 Mar 2016 18:38:24 +0000
Message-ID: <14217.c201910010@nixpkgs.nixlore.dev>
In-Reply-To: <14217@nixpkgs.nixlore.dev>
References: <14217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14217#issuecomment-201910010
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am able to run evince from emacsclient to open a PDF file without defining any environment variable in the emacs' systemd unit definition. Probably the GTK variables are there because of any application that does not wrap them in its binary. But not wrapping the needed environment variables in the application binary would be a bug, I think.
