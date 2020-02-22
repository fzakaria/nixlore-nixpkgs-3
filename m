From: "fdietze" <fdietze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flutter: init 1.12.13+hotfix.8
Date: Sat, 22 Feb 2020 14:08:28 +0000
Message-ID: <76420.c589959595@nixpkgs.nixlore.dev>
In-Reply-To: <76420@nixpkgs.nixlore.dev>
References: <76420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76420#issuecomment-589959595
X-GitHub-Login: fdietze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

just updated from hotfix.5 to hotfix.8, seems to be broken now: :(
```
❯ flutter run
Launching lib/main.dart on H4113 in debug mode...
                                                                        
FAILURE: Build failed with an exception.                                
                                                                        
* Where:                                                                
Script '/nix/store/h18pjx9j99gm38mr1jbnl1xnl09l7nk3-flutter-stable-1.12.13+hotfix.8-unwrapped/packages/flutter_tools/gradle/flutter.gradle' line: 780
                                                                        
* What went wrong:                                                      
Execution failed for task ':app:compileFlutterBuildDebug'.              
> Process 'command '/nix/store/h18pjx9j99gm38mr1jbnl1xnl09l7nk3-flutter-stable-1.12.13+hotfix.8-unwrapped/bin/flutter'' finished with non-zero exit value 139
                                                                        
* Try:                                                                  
Run with --stacktrace option to get the stack trace. Run with --info or --debug option to get more log output. Run with --scan to get full insights.
                                                                        
* Get more help at https://help.gradle.org                              
                                                                        
BUILD FAILED in 2s                                                      
Running Gradle task 'assembleDebug'...                                  
Running Gradle task 'assembleDebug'... Done                         3.1s
Gradle task assembleDebug failed with exit code 1
```
