From: "Abdullrahman-Dawaliby" <Abdullrahman-Dawaliby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Could not import the zenmapGUI.App module: 'No module named gtk'.
Date: Thu, 02 Mar 2023 21:30:37 +0000
Message-ID: <78211.c1452575776@nixpkgs.nixlore.dev>
In-Reply-To: <78211@nixpkgs.nixlore.dev>
References: <78211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78211#issuecomment-1452575776
X-GitHub-Login: Abdullrahman-Dawaliby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @snakepeek Yes, can you provide a little more clarification on your fix? Thanks in advance!



> I'm still having the same problem, please any help

hi people,
you may found solution but for other guys i want to help
i spent 1 hour finding this but this worked on debian bullseye and it will should work on ubuntu and kali
first go this link 
https://packages.debian.org/buster/python-gtk2
then choose your arch in the end of webpage and select any url and download file
then if you downloaded with browser go to downloads in your terminal then do 
`sudo dpkg -i name of downloaded file`
then you may find error in dependent  so go back to this website https://packages.debian.org/buster/python-gtk2 and select from dependent and select your arch and select url to download and do 
`sudo dpkg -i name of downloaded dependent pkg`
ther reinstall python-gtk2 as described above
