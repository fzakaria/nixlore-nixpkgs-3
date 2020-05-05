From: "jpotier" <jpotier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gspeech: init at 0.9.2
Date: Tue, 05 May 2020 18:29:51 +0000
Message-ID: <86641.c624229403@nixpkgs.nixlore.dev>
In-Reply-To: <86641@nixpkgs.nixlore.dev>
References: <86641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86641#issuecomment-624229403
X-GitHub-Login: jpotier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The other binary seems to run fine though:

```sh
$ ./result/bin/gspeech-cli
gSpeech version 0.9.0
Usage : gSpeech-cli -i "[text to read]" ( or -f [txt file] ) -o [.wav filename] ... -l [optional lang]

Common flags:
-h   --help                   show usage information
-v   --version                show version information
-i   --input-text             text to read
-f   --input-file             file to read (supported only plain txt
-o   --output-file            name of the audio output file (wav type)
-l   --lang                   language

possible languages:
de-DE
en-GB
en-US
es-ES
fr-FR
it-IT
```
