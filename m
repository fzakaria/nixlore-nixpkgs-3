From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 18.03 unknown error 4094
Date: Tue, 10 Apr 2018 14:14:41 +0000
Message-ID: <38673.c380114641@nixpkgs.nixlore.dev>
In-Reply-To: <38673@nixpkgs.nixlore.dev>
References: <38673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38673#issuecomment-380114641
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What filesystem is that? Anything in dmesg? Google claims `Unknown error 4094` is filesystem-related trouble. Can you manually run the `stat` shell command on that path? If that gives the same, can you run strace on that command?
