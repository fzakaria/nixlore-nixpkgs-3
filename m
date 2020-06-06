From: "rochdiboudjehem" <rochdiboudjehem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mendeley 1.19.1 crash
Date: Sat, 06 Jun 2020 14:04:23 +0000
Message-ID: <43461.c640066135@nixpkgs.nixlore.dev>
In-Reply-To: <43461@nixpkgs.nixlore.dev>
References: <43461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43461#issuecomment-640066135
X-GitHub-Login: rochdiboudjehem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mendeleydesktop-1.19.4-linux-x86_64 on kubuntu 19.10 linux 5.3.0-55-generic
QFSFileEngine::open: No file name specified
Tried to access value of unset option
Received signal 6
#0 0x7f59d160b0a5 <unknown>
#1 0x7f59d034c141 <unknown>
#2 0x7f59d160b43d <unknown>
#3 0x7f59d6c6f540 <unknown>
#4 0x7f59cda153eb gsignal
#5 0x7f59cd9f4899 abort
#6 0x7f59cdfb005e QMessageLogger::fatal()
#7 0x7f59d6a2135f <unknown>
#8 0x000000b7adc5 GroupFolderMapper::fetchAllGroups()
#9 0x000000ae2dde RemoteDataStore::loadGroups()
#10 0x000000aed070 RemoteDataStore::RemoteDataStore()
#11 0x00000083741a MainWindow::openRemoteDataStore()
#12 0x000000837892 MainWindow::setupDataStore()
#13 0x000000838948 MainWindow::MainWindow()
#14 0x000000751e73 WidgetFactory::newMainWindow()
#15 0x000000751f94 WidgetFactory::createMainWindow()
#16 0x000000750495 StartupManager::createAndShowMainWindow()
#17 0x000000751981 StartupManager::restart()
#18 0x00000073f480 main
#19 0x7f59cd9f61e3 __libc_start_main
#20 0x000000742729 _start
  r8: 0000000000000000  r9: 00007ffd4ee5cbc0 r10: 0000000000000008 r11: 0000000000000246
 r12: 00007ffd4ee5d210 r13: 00007ffd4ee5d290 r14: 00007ffd4ee5d0b0 r15: 00007ffd4ee5d030
  di: 0000000000000002  si: 00007ffd4ee5cbc0  bp: 00007ffd4ee5d240  bx: 00007f59c9545880
  dx: 0000000000000000  ax: 0000000000000000  cx: 00007f59cda153eb  sp: 00007ffd4ee5cbc0
  ip: 00007f59cda153eb efl: 0000000000000246 cgf: 002b000000000033 erf: 0000000000000000
 trp: 0000000000000000 msk: 0000000000000000 cr2: 0000000000000000
[end of stack trace]
Calling _exit(1). Core file will not be generated.
